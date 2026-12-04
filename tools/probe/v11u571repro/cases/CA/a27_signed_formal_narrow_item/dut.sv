module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic signed [3:0] k);
    casez (k)
      8'sb11111111: f = 4'd1;
      4'bz000:      f = 4'd0;
      default:      f = 4'd9;
    endcase
  endfunction
  assign o = f(4'b1111);
endmodule
