// v11u500 attack: $bits(T) in a signal range and in a localparam range.
module leaf #(parameter type d_t = logic [4:0]) (output logic [7:0] o);
  localparam int D = $bits(d_t);
  localparam logic [$bits(d_t)-1:0] ONES = '1;
  logic [$bits(d_t)-1:0] r;
  assign r = ONES;
  assign o = 8'(r);
endmodule
module dut(output logic [7:0] o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [2:0])) u2 (.o(o2));
endmodule
