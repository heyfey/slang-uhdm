module m #(parameter logic [7:0] D = 8'h1) (output logic x);
  localparam logic [7:0] L = 8'h3;
  logic [7:0] q;
  if (1) begin : g
    initial begin
      if (|L) $display("a");
    end
  end
endmodule
module dut(output logic x, output logic x2, output logic x3);
  m #(.D(8'h5)) u (.x(x));
  m u2 (.x(x2));
  m #(.D(8'h7)) u3 (.x(x3));
endmodule
