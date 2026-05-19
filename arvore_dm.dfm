object DM: TDM
  Height = 615
  Width = 435
  PixelsPerInch = 120
  object RESTClient1: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_arvore' +
      '/nomes/.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg'
    Params = <>
    SynchronizedEvents = False
    Left = 70
    Top = 130
  end
  object RESTRequest1: TRESTRequest
    AssignedValues = [rvConnectTimeout, rvReadTimeout]
    Client = RESTClient1
    Params = <>
    Response = RESTResponse1
    SynchronizedEvents = False
    Left = 60
    Top = 250
  end
  object RESTResponse1: TRESTResponse
    ContentType = 'application/json'
    Left = 60
    Top = 380
  end
  object RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter
    Active = True
    Dataset = tab_nomeF
    FieldDefs = <>
    Response = RESTResponse1
    Left = 50
    Top = 500
  end
  object tab_nomeF: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'Tavo'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'Tconjuge'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'Tfilho'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'Tmae'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'Tpai'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'causamorte'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'cidade'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'falecimento'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'id'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'localmorte'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'mae'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'nascimento'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'nome'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'obs'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'profissao'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'sangue'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'sconjuge'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'smae'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'spai'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'statusx'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'tronco'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'url'
        DataType = ftWideString
        Size = 255
      end>
    IndexDefs = <>
    IndexFieldNames = 'nome'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvUpdateChngFields, uvUpdateMode, uvLockMode, uvLockPoint, uvLockWait, uvRefreshMode, uvFetchGeneratorsPoint, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.LockWait = True
    UpdateOptions.FetchGeneratorsPoint = gpNone
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 90
    Top = 40
    object tab_nomeFTavo: TWideStringField
      FieldName = 'Tavo'
      Size = 255
    end
    object tab_nomeFTconjuge: TWideStringField
      FieldName = 'Tconjuge'
      Size = 255
    end
    object tab_nomeFTfilho: TWideStringField
      FieldName = 'Tfilho'
      Size = 255
    end
    object tab_nomeFTmae: TWideStringField
      FieldName = 'Tmae'
      Size = 255
    end
    object tab_nomeFTpai: TWideStringField
      FieldName = 'Tpai'
      Size = 255
    end
    object tab_nomeFcausamorte: TWideStringField
      FieldName = 'causamorte'
      Size = 255
    end
    object tab_nomeFcidade: TWideStringField
      FieldName = 'cidade'
      Size = 255
    end
    object tab_nomeFfalecimento: TWideStringField
      FieldName = 'falecimento'
      Size = 255
    end
    object tab_nomeFid: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object tab_nomeFlocalmorte: TWideStringField
      FieldName = 'localmorte'
      Size = 255
    end
    object tab_nomeFmae: TWideStringField
      FieldName = 'mae'
      Size = 255
    end
    object tab_nomeFnascimento: TWideStringField
      FieldName = 'nascimento'
      Size = 255
    end
    object tab_nomeFnome: TWideStringField
      FieldName = 'nome'
      Size = 255
    end
    object tab_nomeFobs: TWideStringField
      FieldName = 'obs'
      Size = 255
    end
    object tab_nomeFprofissao: TWideStringField
      FieldName = 'profissao'
      Size = 255
    end
    object tab_nomeFsangue: TWideStringField
      FieldName = 'sangue'
      Size = 255
    end
    object tab_nomeFsconjuge: TWideStringField
      FieldName = 'sconjuge'
      Size = 255
    end
    object tab_nomeFsmae: TWideStringField
      FieldName = 'smae'
      Size = 255
    end
    object tab_nomeFspai: TWideStringField
      FieldName = 'spai'
      Size = 255
    end
    object tab_nomeFstatusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
    object tab_nomeFtronco: TWideStringField
      FieldName = 'tronco'
      Size = 255
    end
    object tab_nomeFurl: TWideStringField
      FieldName = 'url'
      Size = 255
    end
  end
  object RESTClient2: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_arvore' +
      '/nomes/.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg'
    Params = <>
    SynchronizedEvents = False
    Left = 220
    Top = 500
  end
  object RESTRequest2: TRESTRequest
    AssignedValues = [rvConnectTimeout, rvReadTimeout]
    Client = RESTClient2
    Params = <>
    Response = RESTResponse2
    SynchronizedEvents = False
    Left = 230
    Top = 390
  end
  object RESTResponse2: TRESTResponse
    ContentType = 'application/json'
    Left = 240
    Top = 270
  end
  object RESTResponseDataSetAdapter2: TRESTResponseDataSetAdapter
    Active = True
    Dataset = tab_filtro
    FieldDefs = <>
    Response = RESTResponse2
    Left = 250
    Top = 150
  end
  object tab_filtro: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'Tavo'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'Tconjuge'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'Tfilho'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'Tmae'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'Tpai'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'causamorte'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'cidade'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'falecimento'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'id'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'localmorte'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'mae'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'nascimento'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'nome'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'obs'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'profissao'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'sangue'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'sconjuge'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'smae'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'spai'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'statusx'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'tronco'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'url'
        DataType = ftWideString
        Size = 255
      end>
    IndexDefs = <>
    IndexFieldNames = 'id'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvUpdateChngFields, uvUpdateMode, uvLockMode, uvLockPoint, uvLockWait, uvRefreshMode, uvFetchGeneratorsPoint, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.LockWait = True
    UpdateOptions.FetchGeneratorsPoint = gpNone
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 250
    Top = 50
    object tab_filtroTconjuge: TWideStringField
      FieldName = 'Tconjuge'
      Size = 255
    end
    object tab_filtroTfilho: TWideStringField
      FieldName = 'Tfilho'
      Size = 255
    end
    object tab_filtroTmae: TWideStringField
      FieldName = 'Tmae'
      Size = 255
    end
    object tab_filtroTpai: TWideStringField
      FieldName = 'Tpai'
      Size = 255
    end
    object tab_filtroid: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object tab_filtromae: TWideStringField
      FieldName = 'mae'
      Size = 255
    end
    object tab_filtronome: TWideStringField
      FieldName = 'nome'
      Size = 255
    end
  end
end
