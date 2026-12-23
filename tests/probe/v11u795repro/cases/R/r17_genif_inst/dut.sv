module sub(output logic [7:0] o);
  function automatic logic [7:0] pick(int k);
    case (k)
      1: return 8'd21;
      2: return 8'd22;
    endcase
    return 8'd20;
  endfunction
  assign o = pick(2);
endmodule
module top #(parameter bit E = 1) (output logic [7:0] o [2]);
  if (E) begin : g
    sub u0 (.o(o[0]));
    sub u1 (.o(o[1]));
  end
endmodule
