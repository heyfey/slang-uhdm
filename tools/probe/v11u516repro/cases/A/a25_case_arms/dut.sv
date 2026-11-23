module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [7:0] r;
    case (m)
      8'h5: r = '1;
      default: r = '0;
    endcase
    return r;
  endfunction
  assign y = f(8'h5);
endmodule
