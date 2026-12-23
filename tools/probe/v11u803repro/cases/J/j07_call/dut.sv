`define CL(OP) ff(NO``OP) + 1
module top(output int y);
  localparam int NOEEEEE = 2;
  function automatic int ff(int a); return a * 3; endfunction
  assign y = `CL(EEEEE);
endmodule
