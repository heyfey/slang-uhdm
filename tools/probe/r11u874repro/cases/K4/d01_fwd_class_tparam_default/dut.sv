// K4a (residue of ClassExtendParam): a type parameter's default names a class the package declares LATER
package p;
  class a #(type REQ = item, type RSP = REQ);
  endclass
  class item;
  endclass
endpackage
