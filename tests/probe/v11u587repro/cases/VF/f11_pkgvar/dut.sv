package p;
  logic [3:0] v;
endpackage
module dut (output logic y);
  always_comb begin
    y = 1'b0;
    foreach (p::v[i]) y = y ^ p::v[i];
  end
endmodule
