module m #(parameter logic [7:0] D = 8'h1) (output logic x);
  localparam logic [7:0] L = 8'h3;
  for (genvar i = 0; i < 3; i++) begin : g
    always_comb begin
      x = 1'b0;
      assert (|L);
    end
  end
endmodule
module dut(output logic x);
  m #(.D(8'h5)) u (.x(x));
endmodule
