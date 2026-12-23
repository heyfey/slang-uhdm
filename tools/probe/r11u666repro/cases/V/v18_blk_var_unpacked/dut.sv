module dut(input logic [7:0] a, output logic [7:0] y);
  always_comb begin
    var [7:0] t [2];
    t[0] = a;
    t[1] = ~a;
    y = t[0] ^ t[1];
  end
endmodule
