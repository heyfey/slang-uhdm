module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'b00000001, 8'bx0000000, 8'b00011111: f = 4'd1;
      default:     f = 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
