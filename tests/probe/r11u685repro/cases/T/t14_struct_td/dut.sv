interface bif #(parameter int W = 8);
  typedef struct packed { logic [W-1:0] x; } a_t;
  a_t a;
endinterface
module dut (input logic [7:0] d, output logic [7:0] q);
  bif i();
  assign i.a = d;
  assign q = i.a;
endmodule
