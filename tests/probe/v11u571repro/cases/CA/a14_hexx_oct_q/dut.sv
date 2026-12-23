module dut(output logic [3:0] o, output logic [3:0] p, output logic [3:0] q);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'h01:   f = 4'd1;
      8'hx0:   f = 4'd0;
      default: f = 4'd9;
    endcase
  endfunction
  function automatic logic [3:0] g(input logic [5:0] k);
    case (k)
      6'o01:   g = 4'd1;
      6'oz0:   g = 4'd0;
      default: g = 4'd9;
    endcase
  endfunction
  function automatic logic [3:0] h(input logic [3:0] k);
    casex (k)
      4'd1:    h = 4'd1;
      4'b?111: h = 4'd0;
      default: h = 4'd9;
    endcase
  endfunction
  assign o = f(8'h1F);
  assign p = g(6'o17);
  assign q = h(4'd7);
endmodule
