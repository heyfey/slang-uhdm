// while loop with a runtime condition holding a whole fill
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    logic [7:0] n;
    b = '0;
    n = i;
    while (n != 0) begin
      b = '1;
      n = n >> 1;
    end
    return b;
  endfunction
  assign y = f(s);
endmodule
