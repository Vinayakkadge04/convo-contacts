import '../database/database_helper.dart';
import '../models/contact_model.dart';

class ContactRepository {

  final DbHelper dbHelper = DbHelper.getInstance;


  Future<List<ContactModel>> getAllContacts() async {
    final data = await dbHelper.getAllContacts();
    return data
        .map(
          (e) => ContactModel.fromMap(e),
    ).toList();
  }

  Future<bool> addContact(ContactModel contact) async {
    return await dbHelper.addContact(
      data: contact.toMap(),
    );
  }

  Future<bool> updateContact(ContactModel contact) async {
    return await dbHelper.updateContact(
      data: contact.toMap(),
      id: contact.id,
    );
  }


  Future<bool> deleteContact(String id) async {
    return await dbHelper.deleteContact(
      id: id,
    );
  }
}