module m #(parameter logic [7:0] D = 8'h1) (output logic x);
  localparam logic [7:0] L = 8'h3;
  if (1) begin : g
    always_comb begin
      x = 1'b0;
      assert (|L);
    end
  end
endmodule
module dut(output logic x, output logic x2, output logic x3);
  m #(.D(8'h5)) u (.x(x));
  m u2 (.x(x2));
  m #(.D(8'h7)) u3 (.x(x3));
endmodule
