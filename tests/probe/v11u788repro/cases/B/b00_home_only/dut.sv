// § hierCallArgProviderDef788
// the HOME package alone (no importing package): `str.substr(s, e - 1)`
package up;
  function automatic string h(string str, int s, int e);
    return str.substr(s, e - 1);
  endfunction
endpackage
module top;
  import up::*;
endmodule
