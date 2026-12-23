package up;
  function automatic string h(string str, int s, int e);
    string r;
    r = str.substr(s, e - 1);
    if (str.getc(s) == 8'h41) r = {r, str.substr(e, s)};
    return r;
  endfunction
  function automatic int g(string a, string b, int i);
    return a.compare(b) + b.getc(i) + a.len();
  endfunction
  task automatic t(input string str, input int s, output int o);
    o = str.getc(s);
  endtask
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
package c;
  import b::*;
endpackage
module top;
  import c::*;
endmodule
