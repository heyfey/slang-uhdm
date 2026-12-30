function automatic void uf();
  begin : ub
    int k;
    k = 1;
    $my_t(k);
  end
endfunction
module top;
  initial uf();
endmodule
