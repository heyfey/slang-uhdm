package pk; localparam int W = 3; endpackage
module dut (input logic [pk::W-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
