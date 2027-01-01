module memory;
  for (genvar g = 0; g < 2; g++) begin : row
    reg [15:0] mem [0:3];
  end
endmodule

module top;
  memory i_mem();
  assign i_mem.row[0].mem[0] = 16'h0;
endmodule
