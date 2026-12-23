// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::fsm;

import basis;

// A table-driven state machine over a state enum and an event enum. Each transition in the table
// says which state an event leads to from a given state. One transition handler can be set, and 
// it is called before the state changes, and can cancel the transition.

excuse
{
	INVALID_TRANSITION,
	TRANSITION_CANCELED,
}

enum HandlerResult : char
{
	CONTINUE,
	CANCEL, // The transition fails with TRANSITION_CANCELED.
	CANCEL_NO_ERROR, // The transition is skipped without an error.
}

struct Transition <State, Event>
{
	Event event;
	State from;
	State to;
}

struct Fsm <State, Event>
{
	State state;

	// Indexed by from * stateCount + to.
	bool[State::values.len * State::values.len] validTransitions;

	// Indexed by from * eventCount + event. Holds the target state + 1, or 0 if the event is not defined for the state.
	int[State::values.len * Event::values.len] eventTargets;

	// Params: event, from state, to state.
	RetDelegate3{Event, State, State, HandlerResult} transitionHandler;
}

//----------------------------------------------------

fn void Fsm.init(&self, Transition{State, Event}[] transitions, State initialState)
{
	*self = { .state = initialState };

	foreach (t : transitions)
	{
		self.validTransitions[t.from.ordinal * State::values.len + t.to.ordinal] = true;
		self.eventTargets[t.from.ordinal * Event::values.len + t.event.ordinal] = (int)t.to.ordinal + 1;
	}
}

fn State Fsm.currentState(&self)
{
	return self.state;
}

fn bool Fsm.canTransitionTo(&self, State newState)
{
	return self.validTransitions[self.state.ordinal * State::values.len + newState.ordinal];
}

// Triggers the transition the event leads to from the current state.
fn void? Fsm.doEvent(&self, Event event)
{
	int target = self.eventTargets[self.state.ordinal * Event::values.len + event.ordinal];
	if (target == 0) return INVALID_TRANSITION~;

	State newState = State::from_ordinal(target - 1);

	// An unbound handler lets every transition through.
	switch (self.transitionHandler.call(event, self.state, newState) ?? HandlerResult.CONTINUE)
	{
		case CONTINUE:
			break;
		case CANCEL:
			return TRANSITION_CANCELED~;
		case CANCEL_NO_ERROR:
			return;
	}

	self.state = newState;
}

// Sets the state without calling the transition handler. The transition is only validated if
// checkValidTransition is true.
fn void? Fsm.transitionToSilently(&self, State newState, bool checkValidTransition)
{
	if (checkValidTransition && !self.canTransitionTo(newState)) return INVALID_TRANSITION~;

	self.state = newState;
}
