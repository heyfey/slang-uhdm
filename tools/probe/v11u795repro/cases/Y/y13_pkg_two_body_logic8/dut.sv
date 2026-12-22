package pk;
  function automatic int pick(int k);
    case (k)
      0: return 5;
      1, 2: return 6;
    endcase
    return 9;
  endfunction
endpackage
module top(output logic [7:0] o, output logic [7:0] p);
  import pk::*;
  assign o = pick(2);
  assign p = pick(2);
endmodule
