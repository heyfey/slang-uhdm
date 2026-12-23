// constant case selector, first statement
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    case (2'b01)
      2'b01: b = '1;
      default: b = '0;
    endcase
    return b & i;
  endfunction
  assign y = f(s);
endmodule
