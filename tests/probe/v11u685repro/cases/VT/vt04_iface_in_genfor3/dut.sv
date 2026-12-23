interface bif #(parameter int W = 8);
  typedef bit [W-1:0] a_t;
  a_t a;
endinterface
module dut (input logic [7:0] d, output logic [7:0] q [3]);
  for (genvar k = 0; k < 3; ++k) begin : g
    bif #(.W(8 + k)) i();
    assign i.a = d;
    assign q[k] = i.a[7:0];
  end
endmodule
