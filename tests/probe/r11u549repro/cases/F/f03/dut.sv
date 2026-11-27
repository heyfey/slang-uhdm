// whole-variable '1 inside a case arm the run cannot reach (runtime condition)
module dut(input logic [1:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [1:0] k);
    logic [7:0] b;
    b = '0;
    case (k)
      2'b00: b = '1;
      default: b = '0;
    endcase
    return b;
  endfunction
  assign y = f(s);
endmodule
