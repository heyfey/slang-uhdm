module top(input logic [3:0] a, output logic y);
  function automatic logic f(logic [3:0] x);
    localparam int I = 2;
    localparam logic [3:0] V = 4'h9;
    logic r;
    case (x)
      V: r = x[I];
      default: r = 1'b0;
    endcase
    return r;
  endfunction
  assign y = f(a);
endmodule
