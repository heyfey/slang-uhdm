module top(input logic d, output logic q);
  for (genvar i = 0; i < 1; i++) begin : gen
    (* ram_block *)
    logic [7:0] mem [1:0];
  end
  assign q = d;
endmodule
