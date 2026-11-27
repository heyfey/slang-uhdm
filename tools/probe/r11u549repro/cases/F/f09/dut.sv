// case arm a CONSTANT call reaches
module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input logic [1:0] k);
    logic [7:0] b;
    b = '0;
    case (k)
      2'b01: b = '1;
      default: b = '0;
    endcase
    return b;
  endfunction
  assign y = f(2'b01);
endmodule
