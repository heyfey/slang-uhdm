module dut(output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    initial begin
      automatic logic t;
      t = 1'b1;
      x[i] = t;
    end
  end
endmodule
