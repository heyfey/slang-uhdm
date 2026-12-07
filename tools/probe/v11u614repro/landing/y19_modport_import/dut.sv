interface ifc;
  function automatic int f(int a = 1); return a; endfunction
  modport mp(import f);
endinterface
