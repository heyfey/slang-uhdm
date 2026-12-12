interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
endinterface
module dut #(parameter bit P = 1) (input logic [7:0] d, output logic [7:0] q);
  if (P) begin : gi
    bif i();
    assign i.a = d;
    assign q = i.a;
  end
endmodule
