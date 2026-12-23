module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [1:0] g);
    logic [1:0] d;
    logic [3:0] r;
    d[1] = g[0];
    d[0] = g[1];
    case (d)
      2'b00: r = 4'h1;
      2'b01: r = 4'h2;
      2'b10: r = 4'h4;
      default: r = 4'h8;
    endcase
    return r;
  endfunction
  assign y = f(2'b01);
endmodule
