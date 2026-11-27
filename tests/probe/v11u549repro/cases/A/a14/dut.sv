// static function, whole fill in an else arm of a runtime if
module dut(input logic [7:0] s, output logic [7:0] y);
  function logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    if (i == 8'd0) b = 8'd1;
    else b = '1;
    return b;
  endfunction
  assign y = f(s);
endmodule
