// v11u502 VS: a paren-less $unit function with an assoc local and an initialised local.
function int uf;
  int aa [int];
  int k = 3;
  aa[k] = 1;
  return aa.num();
endfunction
module top;
  int r;
  initial r = uf();
endmodule
