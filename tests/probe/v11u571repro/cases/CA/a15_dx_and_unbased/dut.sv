module dut(output logic [3:0] o, output logic [3:0] p);
  function automatic logic [3:0] f(input logic [3:0] k);
    casez (k)
      4'd1:    f = 4'd1;
      4'dx:    f = 4'd0;
      default: f = 4'd9;
    endcase
  endfunction
  function automatic logic [3:0] g(input logic [3:0] k);
    casex (k)
      4'd1:    g = 4'd1;
      'x:      g = 4'd0;
      default: g = 4'd9;
    endcase
  endfunction
  assign o = f(4'd7);
  assign p = g(4'd7);
endmodule
