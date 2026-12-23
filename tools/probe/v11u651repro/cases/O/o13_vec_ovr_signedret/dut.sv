module sub #(parameter logic signed [7:0] P = fv(8'sd1)) (output logic [7:0] o);
  function automatic logic signed [7:0] fv(logic signed [7:0] f);
    return f - 8'sd3;
  endfunction
  assign o = P;
endmodule
module top(output logic [7:0] o, output logic [7:0] q);
  sub #(.P(8'sd9)) a (.o(o));
  sub b (.o(q));
endmodule
