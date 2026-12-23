class types;
  typedef int q_t[];
  q_t q;
endclass
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    initial begin types p = new; end
  end
endmodule
