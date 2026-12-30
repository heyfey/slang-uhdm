interface ifc;
parameter W = 1;
logic [W-1:0] x;
endinterface
module b;
ifc #4 u ();
endmodule
