module dut(input logic c, a, b, output logic y);
  always_comb
    if (c) (* br *) begin
      y = a;
    end else (* br2 *) begin
      y = b;
    end
endmodule
