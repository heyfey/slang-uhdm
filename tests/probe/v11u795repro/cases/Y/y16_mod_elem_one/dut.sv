module top(output logic [7:0] o [2]);
  function automatic int pick(int k);
    case (k)
      0: return 5;
      1, 2: return 6;
    endcase
    return 9;
  endfunction
  assign o[0] = pick(2);
  assign o[1] = 8'd3;
endmodule
