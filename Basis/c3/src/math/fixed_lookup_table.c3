// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::fixed_lookup_table;
import basis;

struct FixedLookupTable <MAX_SIZE>
{
	float[MAX_SIZE * 2] samples;
	sz size;
}

fn void FixedLookupTable.addSample(&self, float x, float y)
{
	basis::@assert(self.size < MAX_SIZE);
	self.samples[self.size * 2] = x;
	self.samples[(self.size * 2) + 1] = y;
	++self.size;
}

fn void FixedLookupTable.clear(&self)
{
	self.size = 0;
}

fn float FixedLookupTable.getYAtX(&self, float x)
{
	basis::@assert(self.size != 0);

	float x0 = self.getXAtIndex(0);
	float y0 = self.getYAtIndex(0);

	if (x < x0) return y0;

	for (sz i = 0; i < self.size; ++i)
	{
		float xi = self.getXAtIndex(i);
		float yi = self.getYAtIndex(i);

		if ((x >= x0) && (x < xi))
		{
			return (y0 + (yi - y0) * (x - x0) / (xi - x0));
		}

		x0 = xi;
		y0 = yi;
	}

	basis::@assert(x >= self.getXAtIndex(self.size - 1));
	return self.getYAtIndex(self.size - 1);
}

fn float FixedLookupTable.getXAtIndex(&self, sz i)
{
	return self.samples[i * 2];
}

fn float FixedLookupTable.getYAtIndex(&self, sz i)
{
	return self.samples[(i * 2) + 1];
}

fn float FixedLookupTable.getMinX(&self)
{
	return self.getXAtIndex(0);
}

fn float FixedLookupTable.getMaxX(&self)
{
	return self.getXAtIndex(self.size - 1);
}

fn float FixedLookupTable.getMinY(&self)
{
	return self.getYAtIndex(0);
}

fn float FixedLookupTable.getMaxY(&self)
{
	return self.getYAtIndex(self.size - 1);
}
