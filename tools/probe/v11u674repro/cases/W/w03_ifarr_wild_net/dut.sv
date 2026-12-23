interface pif (input logic [3:0] t);
  logic [3:0] d;
endinterface
module top (input logic [3:0] t, output logic [3:0] y);
  pif ps[2] (.*);
  assign y = ps[1].d;
endmodule
