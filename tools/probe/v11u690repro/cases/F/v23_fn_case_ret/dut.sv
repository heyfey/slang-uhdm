module top (output logic o [3]);
  function automatic bit f(int a);
    case (a)
      0: return a == 0;
      default: return a > 5;
    endcase
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit H = f(i);
    assign o[i] = H;
  end
endmodule
