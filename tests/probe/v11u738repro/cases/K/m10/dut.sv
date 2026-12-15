`define SIG(NAME_) logic NAME_;
module dut (input logic a, input logic b, output logic [1:0] o);
  for (genvar g = 0; g < 2; g++) begin : gl
    `SIG(x)
    logic z;
    assign x = a; assign z = b;
    assign o[g] = x | z;
  end
endmodule
