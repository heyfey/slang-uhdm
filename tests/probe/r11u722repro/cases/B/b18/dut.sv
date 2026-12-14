module m #(parameter logic [7:0] D = 8'h1) (output logic x);
  localparam logic [7:0] L = 8'h3;
  if (1) begin : g
    always_comb begin
      x = (L == 8'h3);
    end
  end
endmodule
module dut(output logic x);
  m #(.D(8'h5)) u (.x(x));
endmodule
