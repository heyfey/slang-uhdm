module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    case (k)
      1:      f = 4'd1;
      'h1F:   f = 4'd2;
      'bz0:   f = 4'd0;
      default: f = 4'd9;
    endcase
  endfunction
  assign o = f(8'h1F);
endmodule
