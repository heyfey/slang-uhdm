package pk;
  function automatic int unsigned fw(int unsigned f);
    case (f)
      0: return 8; 1: return 16; 2: return 32;
      default: return 0;
    endcase
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int unsigned P = pk::fw(1) + pk::fw(2);
  assign o = P;
endmodule
