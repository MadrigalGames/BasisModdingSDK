// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::host::host;
import basis;

// C3 doesn't have type inheritance in the OO sense, so here is a poor man's
// "base class" implementing some of the methods supported by both the client
// and server type. Add more methods as needed.
struct HostPtr
{
	CppPtr cppPtr;
	Allocator allocator;
	bool isClient;
}

//----------------------------------------------------

fn void HostPtr.initFromClient(&self, ClientPtr client)
{
	self.cppPtr = client.cppPtr;
	self.allocator = client.allocator;
	self.isClient = true;
}

fn void HostPtr.initFromServer(&self, ServerPtr server)
{
	self.cppPtr = server.cppPtr;
	self.allocator = server.allocator;
	self.isClient = false;
}

//----------------------------------------------------

fn CppPtr HostPtr.addRPCListener(&self, OnRPCReceivedFn f, IntPtr userData)
{
	if (self.isClient)
	{
		return self.toClient().addRPCListener(f, userData);
	}
	else
	{
		return self.toServer().addRPCListener(f, userData);
	}
}

fn void HostPtr.removeRPCListener(&self, CppPtr listenerPtr)
{
	if (self.isClient)
	{
		self.toClient().removeRPCListener(listenerPtr);
	}
	else
	{
		self.toServer().removeRPCListener(listenerPtr);
	}
}

fn void HostPtr.sendNetworkMessageToHostID(&self, char[] data, bool reliable, int hostID)
{
	if (self.isClient)
	{
		self.toClient().sendNetworkMessageToHostID(data, reliable, hostID);
	}
	else
	{
		self.toServer().sendNetworkMessageToHostID(data, reliable, hostID);
	}
}

fn void HostPtr.sendNetworkMessageToPeer(&self, char[] data, bool reliable, CppPtr peerCppPtr)
{
	if (self.isClient)
	{
		self.toClient().sendNetworkMessageToPeer(data, reliable, peerCppPtr);
	}
	else
	{
		self.toServer().sendNetworkMessageToPeer(data, reliable, peerCppPtr);
	}
}

fn MessageNode* HostPtr.createMessageNode(&self, String messageNodeName)
{
	if (self.isClient)
	{
		return self.toClient().createMessageNode(messageNodeName);
	}
	else
	{
		return self.toServer().createMessageNode(messageNodeName);
	}
}

fn GameSessionPtr HostPtr.getGameSession(&self)
{
	if (self.isClient)
	{
		return self.toClient().getGameSession();
	}
	else
	{
		return self.toServer().getGameSession();
	}
}

fn GameStatePtr HostPtr.getGameState(&self)
{
	if (self.isClient)
	{
		return self.toClient().getGameState();
	}
	else
	{
		return self.toServer().getGameState();
	}
}

fn int HostPtr.getHostID(&self)
{
	if (self.isClient)
	{
		return self.toClient().getHostID();
	}
	else
	{
		return basis::network::SERVER_HOST_ID;
	}
}

// TODO: Add more methods here as needed...

//----------------------------------------------------

// Casting to Client or Server:

fn ClientPtr HostPtr.toClient(&self)
{
	basis::@assert(self.isClient);
	ClientPtr client = { .cppPtr = self.cppPtr, .allocator = self.allocator };
	return client;
}

fn ServerPtr HostPtr.toServer(&self)
{
	basis::@assert(!self.isClient);
	ServerPtr server = { .cppPtr = self.cppPtr, .allocator = self.allocator };
	return server;
}
