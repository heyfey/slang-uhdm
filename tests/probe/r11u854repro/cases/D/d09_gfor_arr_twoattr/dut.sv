module top();
  for (genvar i = 0; i < 1; i = i + 1) begin : gen
    (* ram_block, ram_style = "block" *)
    logic [7:0] mem [7:0];
  end
endmodule
