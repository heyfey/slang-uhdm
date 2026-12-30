module mD32 (output logic [7:0] o);
  parameter P = 5;
  localparam C = 1;
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] y;
    assign y = C ? P : 0;
  end
  assign o = 8'd0;
endmodule
