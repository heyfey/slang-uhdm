// whole-variable '1 in a for-loop body, runtime argument
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    logic [7:0] c;
    b = '0;
    for (int j = 0; j < 2; j++) begin
      c = '1;
      b = b ^ i;
    end
    return b & c;
  endfunction
  assign y = f(s);
endmodule
