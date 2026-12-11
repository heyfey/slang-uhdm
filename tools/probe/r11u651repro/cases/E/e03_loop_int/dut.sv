package pk;
  function automatic int unsigned fw(int unsigned f);
    case (f)
      0: return 8; 1: return 16; 2: return 32;
      default: return 0;
    endcase
  endfunction
  function automatic int unsigned sum();
    automatic int unsigned s = 0;
    for (int unsigned i = 0; i < 3; i++)
      s += fw(i);
    return s;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int unsigned P = pk::sum();
  assign o = P;
endmodule
