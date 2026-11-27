// two functions, one with an arm (runtime) and one whole, both cont-assign rhs
module dut(input logic [7:0] s, output logic [7:0] y, output logic [7:0] z);
  function automatic logic [7:0] g(input logic [7:0] i);
    logic [7:0] b;
    b = '1;
    return b & i;
  endfunction
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    unique case (i[1:0])
      2'd0: b = '0;
      2'd1: b = '1;
      default: b = i;
    endcase
    return b;
  endfunction
  assign y = f(s);
  assign z = g(s);
endmodule
