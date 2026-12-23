module sub #(parameter int W = 8) (input logic [4*W-1:0] a, output logic [4*W-1:0] o);
  typedef logic [W-1:0] e_t;
  e_t [1:0][1:0] v;
  assign v = a;
  assign o = v;
endmodule
module dut (input logic [31:0] a, output logic [31:0] o, output logic [15:0] o2);
  sub #(.W(8)) s8(.a(a), .o(o));
  sub #(.W(4)) s4(.a(a[15:0]), .o(o2));
endmodule
