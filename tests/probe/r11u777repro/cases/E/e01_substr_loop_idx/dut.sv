package up;
  class comp;
    int m;
    extern function int lookup(string name);
  endclass
  function int comp::lookup(string name);
    int name_length;
    name_length = name.len();
    for (int i = 0; i < name_length; i++) begin
      if ((name.substr(i, (i+1)) == "..") || (name[i] == "*")) begin
        return 0;
      end
    end
    return 1;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::comp o;
  initial begin
    o = new;
    $display(o.lookup("a.b"), ap::k);
  end
endmodule
