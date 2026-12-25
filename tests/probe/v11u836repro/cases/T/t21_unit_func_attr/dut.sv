(* k = "v" *) function automatic int uf(input int x);
  return x * 2;
endfunction
module top(output int y);
  assign y = uf(2);
endmodule
