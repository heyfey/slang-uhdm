module dut(input logic [7:0] a, input logic [3:0] b, output logic [7:0] o);
  always_comb begin
    logic [7:0] p;
    p = a;
    begin
      p[3:0] = b;
      o = p;
    end
  end
endmodule
