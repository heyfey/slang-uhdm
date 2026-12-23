module top ();
  function automatic int g();
    typedef int a_t[string];
    a_t a;
    a["k"] = 1;
    return a.size();
  endfunction
endmodule
