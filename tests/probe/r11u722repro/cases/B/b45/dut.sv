module m #(parameter logic [7:0] D = 8'h1) (output logic x);
  localparam logic [7:0] L = 8'h3;
  logic [7:0] q;
  if (1) begin : g
    initial begin
      for (int k = 0; k < L; k++) x = 1'b0;
    end
  end
endmodule
module dut(output logic x);
  m #(.D(8'h5)) u (.x(x));
endmodule
